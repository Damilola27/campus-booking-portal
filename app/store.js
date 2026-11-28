// In-memory store (limitation: data is lost on restart)
const bookings = [];

module.exports = {
  all: () => bookings,
  add: (b) => bookings.push(b),
  has: (resourceId, slotStart) =>
    bookings.some((b) => b.resourceId === resourceId && b.slotStart === slotStart),
  clear: () => (bookings.length = 0),
};
